package phonenumber

import "errors"

func Number(phoneNumber string) (string, error) {
	digits := make([]byte, 0, len(phoneNumber))
	for i := 0; i < len(phoneNumber); i++ {
		c := phoneNumber[i]
		if c >= '0' && c <= '9' {
			digits = append(digits, c)
		}
	}

	switch len(digits) {
	case 11:
		if digits[0] != '1' {
			return "", errors.New("11-digit number must start with 1")
		}
		digits = digits[1:]
	case 10:
		// already 10 digits
	default:
		return "", errors.New("invalid number of digits")
	}

	if digits[0] < '2' || digits[0] > '9' {
		return "", errors.New("area code cannot start with 0 or 1")
	}
	if digits[3] < '2' || digits[3] > '9' {
		return "", errors.New("exchange code cannot start with 0 or 1")
	}

	return string(digits), nil
}

func AreaCode(phoneNumber string) (string, error) {
	num, err := Number(phoneNumber)
	if err != nil {
		return "", err
	}
	return num[:3], nil
}

func Format(phoneNumber string) (string, error) {
	num, err := Number(phoneNumber)
	if err != nil {
		return "", err
	}
	return "(" + num[:3] + ") " + num[3:6] + "-" + num[6:], nil
}
