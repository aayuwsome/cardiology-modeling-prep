load edv_esv.mat

ef = (edv-esv)./edv;

for(i=1:length(ef))
    fprintf('EDV: %d, ESV: %d, ', edv(i), esv(i));
    if(isinf(ef(i))==true) || (isnan(ef(i))==true)
        fprintf('cannot compute EF\n');
    else
        fprintf('EF: %f\n', ef(i));
    end
end



