function [ehuf, BITS, HUFFVAL] = HufCodTables_custom(x)

    FREQ = Freq256(x);    
    [BITS, HUFFVAL] =  HSpecTables(FREQ);
    [HUFFSIZE, HUFFCODE] = HCodeTables(BITS, HUFFVAL);
    [EHUFCO, EHUFSI] = HCodingTables(HUFFSIZE, HUFFCODE, HUFFVAL);
    ehuf=[EHUFCO EHUFSI];

end