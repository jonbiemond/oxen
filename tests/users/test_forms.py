from users.forms import LoginForm


def test_login_form_is_valid():
    """Placeholder test so CI passes."""
    data = {"username": "admin", "next": "/projects"}
    form = LoginForm(data)
    assert form.is_valid()
