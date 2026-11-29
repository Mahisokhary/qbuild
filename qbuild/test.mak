GCC_FLAGS += \
	-DTEST_QBUILD_PLATFORM_HOST_NAME='"$(shell uname | tr '[:upper:]' '[:lower:]')"' \

QBUILD_TEST_OBJS := $(patsubst %,$(BUILD_DIR)/obj/%.o,$(call RESOLVE_TEST_SOURCES,qbuild,.c))

$(BUILD_DIR)/qbuild_test: $(QBUILD_TEST_OBJS) | $(BUILD_DIR)/libqbuild.so
	$(info > Linking $@)
	gcc $(GCC_FLAGS) $(QBUILD_TEST_OBJS) -o $@ -lqbuild

.PHONY: qbuild_test
qbuild_test: $(BUILD_DIR)/qbuild_test
	$<

TEST_TARGETS += qbuild_test

