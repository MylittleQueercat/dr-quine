#include <stdio.h>

/* This comment is outside main. */
static int	print_source(void)
{
	const char	*source = "#include <stdio.h>%1$c%1$c/* This comment is outside main. */%1$cstatic int%4$cprint_source(void)%1$c{%1$c%4$cconst char%4$c*source = %2$c%3$s%2$c;%1$c%1$c%4$creturn (printf(source, 10, 34, source, 9) < 0);%1$c}%1$c%1$cint%4$cmain(void)%1$c{%1$c%4$c/* This comment is inside main. */%1$c%4$cif (print_source() != 0)%1$c%4$c%4$creturn (1);%1$c%4$creturn (0);%1$c}%1$c";

	return (printf(source, 10, 34, source, 9) < 0);
}

int	main(void)
{
	/* This comment is inside main. */
	if (print_source() != 0)
		return (1);
	return (0);
}
