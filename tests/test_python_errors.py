# Functions used by the test_python_error_* tests: each of them makes
# myanon stop with a non-zero exit status.

def raises(value):
    raise ValueError("boom")


def not_a_string(value):
    return None


def exits(value):
    raise SystemExit(0)
