FFLAGS="-std=legacy -g -fdec-structure -Wall -Werror -Wextra -Wconversion -fsanitize=address"

gfortran $FFLAGS -c *.f
gfortran $FFLAGS *.o -o struct

