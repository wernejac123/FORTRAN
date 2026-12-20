FFLAGS="-std=legacy -g -Wall -Werror -Wextra -Wconversion -fsanitize=address"

gfortran $FFLAGS -c *.f
gfortran $FFLAGS *.o -o rswap
