package choice_types.constant_in_choice_case;

const uint8 UINT8_CONST = 13;

enum uint8 ValueOfEnum
{
    ZERO = 0,
    ONE = 1,
    TWO = 2
};

const uint8 VALUEOF_CONST = valueof(ValueOfEnum.TWO); // = 2, defined via a built-in function

choice ConstantInChoiceCase(uint8 selector) on selector
{
    case 0:
        uint32 zeroCase;
    case UINT8_CONST:
        uint8 constCase;
    case valueof(ValueOfEnum.ONE):  // built-in function used directly in a case (= 1)
        uint8 valueOfCase;
    case VALUEOF_CONST:             // constant defined via a built-in function (= 2)
        uint8 valueOfConstCase;
};
