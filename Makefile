APP=recsh
BUILD_DIR=build

build:
	mkdir -p $(BUILD_DIR)
	go build -o $(BUILD_DIR)/$(APP) .

run: build
	./$(BUILD_DIR)/$(APP)

clean:
	rm -rf $(BUILD_DIR)

install: build
	cp $(BUILD_DIR)/$(APP) /usr/local/bin/$(APP)
