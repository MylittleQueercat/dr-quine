#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>

int	main(void)
{
	int		index = 5;
	int		status;
	FILE		*file;
	char		name[32];
	char		command[256];
	const char	*source = "#include <stdio.h>%1$c#include <stdlib.h>%1$c#include <sys/wait.h>%1$c%1$cint%4$cmain(void)%1$c{%1$c%4$cint%4$c%4$cindex = %5$d;%1$c%4$cint%4$c%4$cstatus;%1$c%4$cFILE%4$c%4$c*file;%1$c%4$cchar%4$c%4$cname[32];%1$c%4$cchar%4$c%4$ccommand[256];%1$c%4$cconst char%4$c*source = %2$c%3$s%2$c;%1$c%1$c%4$cif (index < 0)%1$c%4$c%4$creturn (0);%1$c%4$cif (snprintf(name, sizeof(name), %2$cSully_%%d.c%2$c, index) < 0)%1$c%4$c%4$creturn (1);%1$c%4$cfile = fopen(name, %2$cw%2$c);%1$c%4$cif (file == NULL)%1$c%4$c%4$creturn (1);%1$c%4$cstatus = fprintf(file, source, 10, 34, source, 9, index - 1);%1$c%4$cif (fclose(file) != 0 || status < 0)%1$c%4$c%4$creturn (1);%1$c%4$cstatus = snprintf(command, sizeof(command), %2$cclang -Wall -Wextra -Werror %%s -o Sully_%%d && ./Sully_%%d%2$c, name, index, index);%1$c%4$cif (status < 0 || (size_t)status >= sizeof(command))%1$c%4$c%4$creturn (1);%1$c%4$cstatus = system(command);%1$c%4$cif (status == -1 || !WIFEXITED(status) || WEXITSTATUS(status) != 0)%1$c%4$c%4$creturn (1);%1$c%4$creturn (0);%1$c}%1$c";

	if (index < 0)
		return (0);
	if (snprintf(name, sizeof(name), "Sully_%d.c", index) < 0)
		return (1);
	file = fopen(name, "w");
	if (file == NULL)
		return (1);
	status = fprintf(file, source, 10, 34, source, 9, index - 1);
	if (fclose(file) != 0 || status < 0)
		return (1);
	status = snprintf(command, sizeof(command), "clang -Wall -Wextra -Werror %s -o Sully_%d && ./Sully_%d", name, index, index);
	if (status < 0 || (size_t)status >= sizeof(command))
		return (1);
	status = system(command);
	if (status == -1 || !WIFEXITED(status) || WEXITSTATUS(status) != 0)
		return (1);
	return (0);
}
