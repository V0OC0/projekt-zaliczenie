def dzielenie(a, b):
    if b == 0:
        raise ValueError("Nie można dzielić przez zero")
    return a / b

if __name__ == "__main__":
	print(dzielenie(4,4))
