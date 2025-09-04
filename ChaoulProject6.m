% Julian Chaoul 
% Project 6 
% Once again apologies for the lateness of the project, I spent a long time
% trying to figure everything out and I think it finally works
a = -2:0.01:2; 
y1 = (1 + sqrt(1 + 4 * a)) / 2; 
y2 = (1 - sqrt(1 + 4 * a)) / 2; 
y3 = zeros(size(a)); 
y1(~isreal(y1)) = NaN;
y2(~isreal(y2)) = NaN;


v = VideoWriter('BifurcationMovie', 'MPEG-4');
v.FrameRate = 20;
open(v);


tspan = [0 3];
initialconditions = -1.75:0.5:2.75;

for ii = 1:length(a)
    curr = a(ii);
    figure(1); clf;
    
    %Left SUBPLOT
    subplot(1, 2, 1);
    hold on;
    for y0 = initialconditions
        [t, y] = ode45(@(t, y) -y.^3 + y.^2 + curr * y, tspan, y0);
        plot(t, y, 'k');
    end
    exacty1 = (1 + sqrt(1 + 4 * curr)) / 2;
    exacty2 = (1 - sqrt(1 + 4 * curr)) / 2;
    if isreal(exacty1)
       plot(tspan, [exacty1, exacty1], 'r', 'LineWidth', 1.5); 
    end
    if isreal(exacty2)
         plot(tspan, [exacty2, exacty2], 'r', 'LineWidth', 1.5);
    end
    plot(tspan, [0, 0], 'r', 'LineWidth', 1.5);
    hold off;
    title('Solutions to IVP');
    xlabel('t');
    ylabel('y');
    xlim(tspan);
    ylim([-2, 3]);

    % Right SUBPlot
    subplot(1, 2, 2);
    hold on;
    plot(a, y1, 'k', 'LineWidth', 1.0); 
    plot(a, y2, 'k', 'LineWidth', 1.0); 
    plot(a, y3, '--k', 'LineWidth', 1.0); 
    plot([curr, curr], [-2, 3], 'b', 'LineWidth', 2); 
    plot(curr, exacty1, 'ro', 'MarkerFaceColor', 'r'); 
    plot(curr, exacty2, 'ro', 'MarkerFaceColor', 'r');  
    hold off;
    title('Bifurcattion diagram');
    xlabel('a');
    ylabel('y');

    
    frame = getframe(gcf);
    writeVideo(v, frame);
end

close(v);

