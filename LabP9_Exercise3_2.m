%% DSP Project 3.2

%% Lab 3.2.1

q = 0.9;
r = 0.9;
M = 22;
L = 0:M;

xin = [1, zeros(1, 25)];

bbw = [1 -q];
bby = r .^ L;

h1 = firfilt(bbw, xin);
hout = firfilt(bby, h1);

figure(3);
stem(1:length(hout), hout);
title('response of system');
xlabel('index n')
ylabel('h(n) out')

% Hand written work submitted in folder. Matches plot from above.

% C) For perfect deconvolutions, the convolution of h1 and h2 would be the 
% dirac delta function. Therefore the system that comes out is itself. 
% Anything convolved with the delta function is itself. 

%% 3.2.2
load echart.mat

y1H = conv2(echart, bbw);
ech90 = conv2(y1H, bbw');

y1V = conv2(ech90, bby);
ech90recon = conv2(y1V, bby');

figure(4);
imshow(echart, []);
title('echart original')

figure(5);
imshow(ech90, []);
title('echart h1')

figure(6);
imshow(ech90recon, []);
title('echart h2')

% The first convolution loses some information that cannot be recovered in
% the second convolution. The first convolution is averaging (similar to 
% the pre-lab and section 3.1) so we see the imagery turn gray by averaging
% white and black. Then, the second FIR filter introduces a delay term
% which is why we see ghosting. This is essentially shifting the samples.
% This is further seen in the second FIR filter convolution, where we shift 
% by w(n-L). 

maxerror = 0.9^22;

% if we solve for h(n) by hand, we can see that we get 
% delta(n) - r^M * delta(n-M)

%% 3.2.3

bby1 = 0.9 .^ (0:11);
bby2 = 0.9 .^ (0:22);
bby3 = 0.9 .^ (0:33);

y = conv2(echart, bbw);
ech9 = conv2(y, bbw');

y1 = conv2(ech9, bby1);
ech91 = conv2(y1, bby1');

y2 = conv2(ech9, bby2);
ech92 = conv2(y2, bby2');

y3 = conv2(ech9, bby3);
ech93 = conv2(y3, bby3');

figure(7);
imshow(echart, []);
title('echart original')

figure(8);
imshow(ech91, []);
title('echart with M = 11')

figure(9);
imshow(ech92, []);
title('echart with M = 22')

figure(10);
imshow(ech93, []);
title('echart with M = 33')

% a) the better signal is the one with the longer M value. This can be seen
% from the equation of h(n) = delta(n) - r^M * delta(n-M). Our error works
% out to be abs(0.9^M). A longer value of M gets smaller error. However,
% the longer value of M adds more shifting to the output. If we run this
% with M = 88, for example, our output is near identical to the input eye
% chart, but shifted and scaled. The scaling comes from r^M, similar to in
% an echo filter. The larger the M, the smaller that first FIR filter
% coefficient and the smaller the image is scaled. 

err1 = 255 * (0.9^12);
err2 = 255 * (0.9^23);
err3 = 255 * (0.9^34);

% the smallest change here is ~7 levels. The human eye cannot perceive
% changes in 1 gray scale level. 