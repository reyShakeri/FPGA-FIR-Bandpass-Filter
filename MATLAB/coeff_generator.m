c = co(:).';
fname = 'fir_coeffs.coe';

fid = fopen(fname,'w');
fprintf(fid,'radix=10;\n');
fprintf(fid,'coefdata=\n');

for k = 1:length(c)
    if k < length(c)
        fprintf(fid,'%.18g,\n', c(k));  
    else
        fprintf(fid,'%.18g;\n', c(k));
    end
end

fclose(fid);