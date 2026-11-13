```bash

# Install UV in Linux
curl -LsSf https://astral.sh/uv/install.sh | sh

#
pip install uv 
pipx install uv 

# check UV version
uv --version 

# list available python versions
uv python list

# create virtual env 
uv venv --python 3.12.13

# 
uv run python --version

# Install UV 
python -m ensurepip --upgrade

#
pip install -e .

# To include development and testing tools specified under your optional blocks, run:
pip install -e .[dev]

uv pip install --python 3.12.13 \
    -e "./databricks-tools-core" \
    -e "./databricks-builder-app" \
    -e "./databricks-mcp-server" \
    -e "./databricks-dqx-app" -q

pip download -d dist cowsay==6.1

# Install using uv pacakage manager
uv init 
uv init testing-demo --package

#
uv run pytest
uv run pytest -v

# 
uv add --dev pytest

# Run Junit Test
uv run pytest tests/test_calculator.py
uv run pytest tests/test_calculator.py::test_add
uv run pytest -k "divide"

#
uv add --dev coverage
uv run coverage run -m pytest
uv run coverage report
uv run coverage report -m

#
uv sync 
uv sync --active
uv sync --active --dev

#
uv build --all
uv build --package app-module
uv build --all --no-sources

uv build --wheel

uv build --wheel \
    -e "./databricks-tools-core" \
    -e "./databricks-builder-app" \
    -e "./databricks-mcp-server" \
    -e "./databricks-dqx-app"

uv run
uv run --package albatross
uv run --package bird-feeder

dist/databricks_tools_core-0.1.0-py3-none-any.whl

#
uv pip install dist/core_module-0.1.0-py3-none-any.whl
uv pip install dist/api_module-0.1.0-py3-none-any.whl
uv pip install dist/app_module-0.1.0-py3-none-any.whl
uv pip install dist/pyspark_module-0.1.0-py3-none-any.whl
uv pip install dist/dqx_module-0.1.0-py3-none-any.whl
uv pip install dist/bd_python_module-0.1.0-py3-none-any.whl

uv tool install dist/bd_notebooks_module-1.0.0-py3-none-any.whl

uv run -m zipfile -c dist/bd_notebooks_module-1.0.0.zip src/main/py/*

uv pip freeze > requirments.txt



# Install Using Pip
python -m pip install --upgrade build
python -m build
pip install --force-install dist/bd_notebooks_module-1.0.0-py3-none-any.whl

# Run Module
python -m module_name.main
python -m com.example.hello
python -m com.example.app

python -m ai_module.apps.crewai.main

```
