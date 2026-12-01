import pytest

from src.pricing import add_vat, apply_discount


def test_apply_discount() -> None:
    """Apply a percentage discount and round the resulting price."""
    assert apply_discount(100.0, 20) == 80.0
    assert apply_discount(19.99, 15) == 16.99


def test_apply_discount_rejects_invalid_percent() -> None:
    """Reject discount percentages outside the supported range."""
    with pytest.raises(ValueError, match="percent must be between 0 and 100"):
        apply_discount(100.0, 101)


def test_add_vat() -> None:
    """Add the default or a custom VAT rate to a price."""
    assert add_vat(100.0) == 120.0
    assert add_vat(50.0, 0.05) == 52.5
