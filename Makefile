ICHOR_VERSION ?= 0.24.0
VERSION ?= 0.2.1
ICHOR := ./bin/ichor

UNAME_S := $(shell uname -s)
UNAME_M := $(shell uname -m)

ifeq ($(UNAME_S),Darwin)
  ICHOR_ASSET := ichor-$(ICHOR_VERSION)-darwin-arm64
else ifeq ($(UNAME_M),aarch64)
  ICHOR_ASSET := ichor-$(ICHOR_VERSION)-linux-arm64
else ifeq ($(UNAME_M),arm64)
  ICHOR_ASSET := ichor-$(ICHOR_VERSION)-linux-arm64
else
  ICHOR_ASSET := ichor-$(ICHOR_VERSION)-linux-x64
endif

.PHONY: setup check test build dist clean

setup:
	@mkdir -p bin
	@echo "Downloading $(ICHOR_ASSET)..."
	@curl -fsSL "https://github.com/yetone/ichor/releases/download/v$(ICHOR_VERSION)/$(ICHOR_ASSET)" -o "$(ICHOR)"
	@chmod +x "$(ICHOR)"
	@rm -rf runtime std
	@curl -fsSL "https://github.com/yetone/ichor/archive/refs/tags/v$(ICHOR_VERSION).tar.gz" | \
		tar -xz --strip-components=1 "ichor-$(ICHOR_VERSION)/runtime" "ichor-$(ICHOR_VERSION)/std"
	@$(ICHOR) --version

check:
	@$(ICHOR) check auru.ichor

test:
	@$(ICHOR) test auru.ichor

build:
	@mkdir -p bin
	@PATH=/nonexistent $(ICHOR) build auru.ichor -o bin/auru

dist: check test
	@mkdir -p dist
	@PATH=/nonexistent $(ICHOR) build auru.ichor --target linux-x64   -o dist/auru-$(VERSION)-linux-x64
	@PATH=/nonexistent $(ICHOR) build auru.ichor --target linux-arm64 -o dist/auru-$(VERSION)-linux-arm64
	@cd dist && (shasum -a 256 auru-$(VERSION)-* > SHA256SUMS.txt 2>/dev/null || sha256sum auru-$(VERSION)-* > SHA256SUMS.txt)
	@ls -lh dist/

clean:
	@rm -rf bin/auru dist
