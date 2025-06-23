import pytest
from kalkulator import dzielenie

def test_dzielenie_poprawne():
    assert dzielenie(10, 2) == 5

def test_dzielenie_przez_zero():
    with pytest.raises(ValueError):
        dzielenie(10, 0)
