"""ข้อ 1: หา item ที่ซ้ำกันระหว่าง list A และ list B แล้ว append ลง list ใหม่"""


def find_duplicates(list_a, list_b):
    lookup = set(list_b)
    result = []
    for item in list_a:
        if item in lookup and item not in result:
            result.append(item)
    return result


if __name__ == "__main__":
    print(find_duplicates([1, 2, 3, 5, 6, 8, 9], [3, 2, 1, 5, 6, 0]))
