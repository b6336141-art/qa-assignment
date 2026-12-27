import pytest

from q1_duplicates import find_duplicates
from q6_cipher import simpleCipher


def test_duplicates():
    assert find_duplicates([1, 2, 3, 5, 6, 8, 9], [3, 2, 1, 5, 6, 0]) == [1, 2, 3, 5, 6]
    assert find_duplicates([], [1]) == []
    assert find_duplicates([1, 1], [1]) == [1]


@pytest.mark.parametrize("text,k,expected", [
    ("VTAOG", 2, "TRYME"),
    ("A", 1, "Z"),
    ("ABC", 0, "ABC"),
    ("ABC", 26, "ABC"),
    ("A", 53, "Z"),
])
def test_cipher(text, k, expected):
    assert simpleCipher(text, k) == expected
