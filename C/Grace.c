#include <fcntl.h>
#include <stdio.h>
#include <unistd.h>

/* Grace writes a copy without reading itself. */
#define FILE "Grace_kid.c"
#define SOURCE "#include <fcntl.h>%1$c#include <stdio.h>%1$c#include <unistd.h>%1$c%1$c/* Grace writes a copy without reading itself. */%1$c#define FILE %2$cGrace_kid.c%2$c%1$c#define SOURCE %2$c%3$s%2$c%1$c#define RUN() int main(void) { int fd = open(FILE, O_WRONLY | O_CREAT | O_TRUNC, 0644); int status; if (fd < 0) return (1); status = dprintf(fd, SOURCE, 10, 34, SOURCE); if (close(fd) < 0 || status < 0) return (1); return (0); }%1$c%1$cRUN()%1$c"
#define RUN() int main(void) { int fd = open(FILE, O_WRONLY | O_CREAT | O_TRUNC, 0644); int status; if (fd < 0) return (1); status = dprintf(fd, SOURCE, 10, 34, SOURCE); if (close(fd) < 0 || status < 0) return (1); return (0); }

RUN()
