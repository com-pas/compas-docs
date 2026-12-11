PYTHON ?= python3.13
VENV   ?= .venv
PY     ?= $(VENV)/bin/python
SPHINX  = $(VENV)/bin/sphinx-build
SOURCE  = docs
BUILD   = _build

.PHONY: install start html clean

install:
	rm -rf $(VENV)
	$(PYTHON) -m venv $(VENV)
	$(VENV)/bin/pip install --upgrade pip
	$(VENV)/bin/pip install -r requirements.txt

start:
	$(VENV)/bin/sphinx-autobuild $(SOURCE) $(BUILD)/html --open-browser

html:
	$(VENV)/bin/sphinx-build -M html $(SOURCE) $(BUILD) -W --keep-going $(SPHINXOPTS)

clean:
	rm -rf $(BUILD)