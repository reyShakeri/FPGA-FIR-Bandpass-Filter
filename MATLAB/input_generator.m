Fs = 200e6;
Nseg = 1000;              
t = (0:Nseg-1)/Fs;

A = 0.9;                

x10 = A*sin(2*pi*10e6*t);
x35 = A*sin(2*pi*35e6*t);
x60 = A*sin(2*pi*60e6*t);

x = [x10, x35, x60];     

x_int16 = int16(round(x * 32767));

fname = 'input.txt';
fid = fopen(fname,'w');
fprintf(fid, '%d\n', x_int16);
fclose(fid);
