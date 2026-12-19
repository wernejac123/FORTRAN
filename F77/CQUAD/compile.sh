FFLAGS="-std=legacy -g -Wall -Werror -Wextra -Wconversion -fsanitize=address"

gfortran $FLAGS -c *.f
gfortran $FFLAGS *.o -o cquad

