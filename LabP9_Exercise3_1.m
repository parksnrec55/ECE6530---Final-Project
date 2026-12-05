%% DSP Lab 3.1


%% 3.1.0
xx = 256*(rem(0:100,50)<10);
nn = 0:length(xx);
bb = [1, -0.9];

ww = firfilt(bb, xx);


figure(3);
subplot(2,1,1);
stem(0:length(xx)-1, xx)
xlim([0 75]);
xlabel('Input Signal x(n)')

subplot(2,1,2);
stem(0:length(ww)-1, ww,'filled') 
xlabel('Filtered Signal w(n)')
xlim([0 75]);

% a) Similar to the prelab, the input values get averaged out from filtering
% so most sample values are zero. The end points do not get averaged and
% are non-zero. 

% b) The length of w(n) is 102 samples and x(n) is 101 samples. The filter has
% two coefficients, so the input and filter will overlap with one extra
% point on the end index. Therefore w(n) is 1 sample longer than x(n).


%% 3.1.1
r = 0.9;
M = 22;
L = 0:M;
bb2 = r .^ L;

yy = firfilt(bb2, ww);

figure(4);
subplot(2,1,1);
stem(1:length(ww), ww)
xlabel('Input Signal w(n)')
xlim([0 length(yy)-1])

subplot(2,1,2);
stem(1:length(yy), yy,'filled') 
xlabel('Filtered Signal y(n)')
xlim([0 length(yy)-1])

figure(5);
nerror = 0:49;
err = yy(1:50) - xx(1:50);
plot(nerror, err);
title("error from y(n) to x(n) in samples 1 to 50")



%% 3.1.2

wce = max(abs(err));
disp(wce)

% This tells us that the filter is not perfect at restoring x(n). The error
% is mostly zero aside from the locations in output y(n) that are negative 
% where our input x(n) would otherwise be zero. The information lost from 
% the first filter is not able to be recovered in the second filter. The 
% error would have to be near zero to not see it. One of the samples is of 
% the order E-14 and it can not be seen on a plot.  


%% 3.1.3
% a) for the echo filter, the value of r should be 0.9 and the value of P
%should be 0.2*8000. P is the required delay, and r is the percent of the
%original signal in the echo that is heard at delay P. 

%  b) our filter coefficients bb are 1, then zeros filled until 0.9 for the
% signal at 1600 samples later. 

load labdat.mat 
 
fs = 8000;
r= 0.9;
P = 0.2*fs;

bb3 = [1, zeros(1, P-1), r];

y13 = firfilt(bb3, x2);

soundsc(x2, fs);
pause; %press any key in the command window to hear the next sound. 
soundsc(y13, fs);
