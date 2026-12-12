SRC_DIR := ./src
BUILD_DIR := ./build

version.lock:
	madlib install

README.md: madlib.json
	pilcrow -i README.md --repo brekk/dye --auto

src/Version.mad: madlib.json
	cat madlib.json | jq ".version" | sed '1s@^@// automatically generated, do not edit manually\nexport VERSION = @' > src/Version.mad

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
