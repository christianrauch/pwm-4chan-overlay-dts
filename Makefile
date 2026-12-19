DTC ?= dtc
OVERLAY := pwm-4chan
DTS := $(OVERLAY)-overlay.dts
DTBO := $(OVERLAY).dtbo

.PHONY: all install load clean

all: $(DTBO)

$(DTBO): $(DTS)
	$(DTC) -@ -I dts -O dtb -o $@ $<

install: $(DTBO)
# Raspberry Pi OS: installs directly to /boot/firmware/overlays
# Ubuntu: requires flash-kernel and copies to both new and current
	@if [ -d "/boot/firmware/overlays" ]; then \
		echo ">> Raspberry Pi OS"; \
		sudo install -D -m 0644 $< "/boot/firmware/overlays/$(DTBO)"; \
	else \
		echo ">> Ubuntu"; \
		sudo flash-kernel; \
		sudo install -D -m 0644 $< "/boot/firmware/new/overlays/$(DTBO)"; \
		sudo install -D -m 0644 $< "/boot/firmware/current/overlays/$(DTBO)"; \
	fi

load: install
	sudo dtoverlay $(OVERLAY)

clean:
	rm -f $(DTBO)
