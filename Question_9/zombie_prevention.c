#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <signal.h>

#define NUM_CHILDREN 3

#ifdef _WIN32

int main() {
    printf("Note: This program demonstrates zombie process prevention concepts.\n");
    printf("On Windows, zombie processes don't exist as they do on Unix/Linux.\n");
    printf("This is a conceptual demonstration of fork/wait behavior.\n\n");
    
    printf("Parent Process Started\n");
    printf("Creating %d child processes conceptually...\n\n", NUM_CHILDREN);
    
    int i;
    
    for (i = 0; i < NUM_CHILDREN; i++) {
        printf("Child %d would be created (simulated)\n", i + 1);
    }
    
    printf("\nParent: All children created. Now cleaning up...\n\n");
    
    for (i = 0; i < NUM_CHILDREN; i++) {
        printf("Parent: Cleaned up child process %d (simulated wait)\n", i + 1);
    }
    
    printf("\nParent: All children cleaned up. No zombie processes!\n");
    printf("Parent process ending.\n");
    
    return 0;
}

#else

#include <sys/wait.h>
#include <sys/types.h>

int main() {
    pid_t pid;
    int i;
    int status;
    
    printf("Parent Process Started (PID: %d)\n", getpid());
    printf("Creating %d child processes...\n\n", NUM_CHILDREN);
    
    for (i = 0; i < NUM_CHILDREN; i++) {
        pid = fork();
        
        if (pid < 0) {
            perror("fork");
            exit(1);
        } else if (pid == 0) {
            pid_t child_pid = getpid();
            printf("Child %d created with PID: %d\n", i + 1, child_pid);
            
            sleep(2 + i);
            printf("Child %d (PID: %d) is exiting...\n", i + 1, child_pid);
            exit(0);
        }
    }
    
    printf("\nParent: All children created. Now waiting for them to finish...\n\n");
    
    for (i = 0; i < NUM_CHILDREN; i++) {
        pid_t child_pid = wait(&status);
        
        if (child_pid > 0) {
            printf("Parent: Cleaned up child process with PID: %d\n", child_pid);
            
            if (WIFEXITED(status)) {
                printf("  Exit status: %d\n", WEXITSTATUS(status));
            }
        }
    }
    
    printf("\nParent: All children cleaned up. No zombies remaining!\n");
    printf("Parent process (PID: %d) exiting...\n", getpid());
    
    return 0;
}

#endif
