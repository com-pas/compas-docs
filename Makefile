PYTHON ?= python3
VENV   ?= .venv
PY      := $(VENV)/bin/python
PIP     := $(PY) -m pip
SOURCE  = docs
BUILD   = _build
DEPS    = $(VENV)/.requirements-installed

.PHONY: install start html clean


$(PY):
	$(PYTHON) -m venv $(VENV)

$(DEPS): requirements.txt | $(PY)
	$(PIP) install --upgrade pip
	$(PIP) install -r requirements.txt
	touch $(DEPS)

install: $(DEPS)

start: install
	$(PY) -m sphinx_autobuild $(SOURCE) $(BUILD)/html --open-browser

html: install
	$(PY) -m sphinx -M html $(SOURCE) $(BUILD) -W --keep-going $(SPHINXOPTS)

clean:
	rm -rf $(BUILD)
