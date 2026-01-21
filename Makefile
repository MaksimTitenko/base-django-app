compile-deps:
	uv pip compile requirements/requirements.in -o requirements/requirements.txt

sync-deps:
	uv pip sync requirements/requirements.txt

deps: compile-deps sync-deps