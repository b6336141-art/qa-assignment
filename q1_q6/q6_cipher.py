"""ข้อ 6: ถอดรหัสโดยถอยหลัง (ทวนเข็มนาฬิกา) k ตัวอักษรบนวงล้อ A-Z"""


def simpleCipher(encrypted: str, k: int) -> str:
    return "".join(chr((ord(c) - ord("A") - k) % 26 + ord("A")) for c in encrypted)


if __name__ == "__main__":
    print(simpleCipher("VTAOG", 2))
