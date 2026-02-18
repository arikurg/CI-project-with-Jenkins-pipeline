.PHONY: lint test package ci clean

lint:
	flake8 src tests

test:
	mkdir -p reports
	PYTHONPATH=. pytest -q --junitxml=reports/junit.xml

package:
	mkdir -p dist
	printf "Build created on $$(date -u +%Y-%m-%dT%H:%M:%SZ)\n" > dist/project-info.txt

ci: lint test package

clean:
	rm -rf .venv .pytest_cache reports dist
