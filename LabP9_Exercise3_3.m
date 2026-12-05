%% DSP Project 


%% 3.3 a, b

load furelise.mat

P = round(0.15*Fsamp);
alpha = 0.95;
coeff1 = 1/(1+alpha);
coeff2 = alpha / (alpha + 1);

b = zeros(1, P+1);
b(1) = coeff1;
b(P+1) = coeff2;

soundsc(FE, Fsamp);
pause;

y1 = firfilt(b, FE);
soundsc(y1, Fsamp);
pause;

% b) the sound we hear is an echo. This is because the second coefficient
% next to the w(n-P) is the echo. If we decrease this coefficient value,
% the sound we hear is predominantly the original music. If we increase
% that sound, the echo is louder. 

% c) the coefficient values were solved by hand and are detailed in the
% code below. 
               

%% part d: reverb

scale = 1 / (1 + alpha)^4;

b_reverb = zeros(1, 4*P + 1);
b_reverb(1)         = scale * 1;
b_reverb(P + 1)     = scale * 4 * alpha;
b_reverb(2*P + 1)   = scale * 6 * alpha^2;
b_reverb(3*P + 1)   = scale * 4 * alpha^3;
b_reverb(4*P + 1)   = scale * alpha^4;

% Filter the song directly in one firfilt call
y4_direct = firfilt(b_reverb, FE);

soundsc(y4_direct, Fsamp);

% similar to part a, we hear an echo. But now, because we are cascading
% filters, we hear four echos added together. This is because we have four
% coefficients with their according delays that are being played at once. 

%% part e plotting

figure(3);
inout(FE, y1, 1, P, 4)
set(findobj(gca, 'Type', 'line'), 'Color', 'b')
title('Original (odd lines) vs. Single Echo y_{echo} (even lines) — 0.15 s Delay');

figure(4);
inout(FE, y4_direct, 1, P, 4)
set(findobj(gca, 'Type', 'line'), 'Color', 'b')
title('Original (odd lines) vs. 4-Stage Reverb y_{reverb} (even lines) — 0.15 s Steps');


% from the plot, we can see the figure 1 echo lines are much smaller in
% amplitude that we can see the original signal better. In figure 2, the
% reverberation echoes are much bigger in amplitude compared to the
% original signal, making it look like the original signal is flatter. This
% makes sense because we are cascading four signals on top of each other. 