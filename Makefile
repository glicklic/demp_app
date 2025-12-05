# 1. Compiler and Flags
CC = gcc
CFLAGS = -Wall -g

# 2. Target Name (The final executable)
TARGET = demo_app

# 3. Source Files (List all your .c files here)
SRCS = main.c math_utils.c

# 4. Object Files (Automatic substitution: main.o math_utils.o)
OBJS = $(SRCS:.c=.o)

# 5. Default Rule (runs when you type 'make')
all: $(TARGET)

# 6. Linking Rule (Connects .o files to make the executable)
# $@ = demo_app (TARGET)
# $^ = main.o math_utils.o (OBJS)
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $^

# 7. Compilation Rule (Turns .c into .o)
# % matches any filename
# $< = The source file (e.g., main.c)
# $@ = The object file (e.g., main.o)
%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

# --- THIS IS THE PART YOCTO NEEDS ---
install:
	install -d $(DESTDIR)/usr/bin
	install -m 0755 $(TARGET) $(DESTDIR)/usr/bin/$(TARGET)

# 8. Clean Rule (Removes generated files)
clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean