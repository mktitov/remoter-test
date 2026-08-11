from greeter import greet


def test_greet():
    assert greet("remoter") == "Hello, remoter!"
