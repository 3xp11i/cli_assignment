#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>
#include <sys/types.h>

#ifdef _WIN32
#include <windows.h>
#endif

volatile int sigterm_received = 0;
volatile int sigint_received = 0;

void handle_sigterm(int sig) {
    printf("\n[Parent] Received SIGTERM signal (signal %d)\n", sig);
    printf("[Parent] Closing gracefully due to SIGTERM...\n");
    sigterm_received = 1;
}

void handle_sigint(int sig) {
    printf("\n[Parent] Received SIGINT signal (signal %d) - Ctrl+C\n", sig);
    printf("[Parent] Exiting due to SIGINT...\n");
    sigint_received = 1;
}

int main() {
#ifdef _WIN32
    printf("[WINDOWS VERSION] Signal handling concepts demonstration\n");
    printf("[Parent] Process Started (simulated)\n");
    printf("[Parent] Setting up signal handlers...\n");
    printf("[Parent] Signal handlers registered (conceptual)\n");
    printf("\n[Parent] Running indefinitely (for conceptual purposes)...\n");
    printf("[Parent] In actual Unix/Linux:\n");
    printf("  - Child 1 would send SIGTERM after 5 seconds\n");
    printf("  - Child 2 would send SIGINT after 10 seconds\n");
    printf("  - Parent would handle each signal gracefully\n\n");
    printf("[Parent] Simulating 10-second run...\n");
    for (int i = 0; i < 5; i++) {
        Sleep(2000);
        printf("[Parent] Running... (iteration %d)\n", i + 1);
    }
    printf("[Parent] Exiting gracefully\n");
    return 0;
#else
    pid_t child1_pid, child2_pid;
    int iteration = 0;
    
    printf("[Parent] Process Started (PID: %d)\n", getpid());
    printf("[Parent] Setting up signal handlers...\n");
    
    signal(SIGTERM, handle_sigterm);
    signal(SIGINT, handle_sigint);
    
    printf("[Parent] Signal handlers registered\n");
    printf("[Parent] SIGTERM handler: Will exit gracefully\n");
    printf("[Parent] SIGINT handler: Ctrl+C will also exit gracefully\n\n");
    
    printf("[Parent] Creating child processes...\n");
    
    child1_pid = fork();
    if (child1_pid < 0) {
        perror("fork");
        exit(1);
    } else if (child1_pid == 0) {
        printf("[Child 1] Created with PID: %d\n", getpid());
        sleep(5);
        printf("[Child 1] Sending SIGTERM to parent (PID: %d)\n", getppid());
        kill(getppid(), SIGTERM);
        exit(0);
    }
    
    child2_pid = fork();
    if (child2_pid < 0) {
        perror("fork");
        exit(1);
    } else if (child2_pid == 0) {
        printf("[Child 2] Created with PID: %d\n", getpid());
        sleep(10);
        printf("[Child 2] Sending SIGINT to parent (PID: %d)\n", getppid());
        kill(getppid(), SIGINT);
        exit(0);
    }
    
    printf("[Parent] All children created. Running indefinitely...\n");
    printf("[Parent] Waiting for signals from children...\n\n");
    
    while (1) {
        printf("[Parent] Waiting... (iteration %d)\n", ++iteration);
        sleep(1);
        
        if (sigterm_received) {
            printf("[Parent] Detected SIGTERM - performing cleanup...\n");
            printf("[Parent] Closing resources gracefully...\n");
            printf("[Parent] Parent exiting with status 0\n");
            exit(0);
        }
        
        if (sigint_received) {
            printf("[Parent] Detected SIGINT - performing cleanup...\n");
            printf("[Parent] Killing child processes...\n");
            kill(child1_pid, SIGKILL);
            kill(child2_pid, SIGKILL);
            printf("[Parent] Child processes killed\n");
            printf("[Parent] Parent exiting with status 1\n");
            exit(1);
        }
    }
    
    return 0;
#endif
}
