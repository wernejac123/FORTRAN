FFLAGS="-std=legacy -g -Wall -Werror -Wextra -Wconversion -fsanitize=address"

gfortran $FFLAGS -c REAL/*.f
gfortran $FFLAGS -c area.f
gfortran $FFLAGS *.o -o area2
echo done
