.PHONY: all clean FORCE

all: README.md

README.md: FORCE guessinggame.sh makefile
	@printf '# Guessing Game Project\n\n' > README.md
	@printf 'This project is a Bash guessing game. Run it with: `bash guessinggame.sh`.\n\n' >> README.md
	@printf 'Date and time of make execution: %s\n\n' "$$(date)" >> README.md
	@printf 'Number of lines in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh)" >> README.md

FORCE:

clean:
	rm -f README.md
