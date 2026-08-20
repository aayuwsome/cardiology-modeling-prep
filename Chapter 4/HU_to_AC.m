function AC_value = HU_to_AC(HU_value)

if (HU_value < -1000) || (HU_value > 3071)
    error('HU_value: %s', 'HU value not in bounds');
else if (HU_value < 0)
    AC_value = 9.3*10^(-5)*HU_value + 0.093;
else
    AC_value = 5.503*10^(-5)*HU_value + 0.093;
end
end
