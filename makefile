.PHONY: all FORCE

all: README.md

README.md: FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash guessing game project." >> README.md
	@echo "" >> README.md
	@echo "## Project Information" >> README.md
	@echo "" >> README.md
	@echo "- **Date and Time:** $$(date)" >> README.md
	@echo "- **Number of lines:** $$(wc -l < guessinggame.sh)" >> README.md
	@echo "" >> README.md
	@echo "## How to Run" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md

FORCE:
