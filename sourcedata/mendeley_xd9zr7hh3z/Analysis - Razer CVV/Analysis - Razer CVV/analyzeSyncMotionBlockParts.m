function [cvv01_lagged, allsync, perfectsync, laggedsync, leader1ratio, leader0ratio] = analyzeSyncMotionBlockParts(subjsStr, dataFolder, numParts)

if (~isnumeric(numParts)), return; end
if (numParts < 1), return; end

if (~exist('dataFolder', 'var')), dataFolder = pwd; end
clearvars -except subjsStr dataFolder numParts;
cvv01_lagged = []; allsync = []; perfectsync = []; laggedsync = []; leader1ratio = []; leader0ratio = [];

set(0,'DefaultTextInterpreter','none')
dataPath = fullfile(dataFolder, subjsStr);

%dataPath = strcat('C:\Users\suser\OneDrive\Lab\MotionSyncExperiment\subject_', subjsStr);
% try
%     dataPath = fullfile(dataFolder, subjsStr);
%     %dataPath = strcat('D:\Rotem\OneDrive\Work\HaifaUniversity\Inbar\Data 28.5.19\Razer\', subjsStr);
%     cd(dataPath);
% % catch
% %     try
% %         dataPath = strcat('D:\Rotem\OneDrive\Work\HaifaUniversity\Lee\FixedData\RAZER\full_data_pairs_fixed\', strcat(subjsStr, '\session2_', condStr, '\razer'));
% %         cd(dataPath);
% catch e
%     fprintf(1,'Error:\n%s',e.message);
%     return;
% end
%end


% try
% cd(strcat(dataPath, '\session1_', condStr, '\razer'));
% catch
%     try
%     cd(strcat(dataPath, '\session2_', condStr, '\razer'));
%     catch
%     end
% end


%P0 = P0(1:5:end,:);
%P1 = P1(1:5:end,:);

%V0 = P0(2:end,:) - P0(1:end-1,:);
%V1 = P1(2:end,:) - P1(1:end-1,:);

try
    P0 = dlmread(fullfile(dataPath, 'Positions_0.txt'));
    %P0 = P0(1:4:end,:); % fix a bug in the data - sample written every 1ms but data actually updated only every 4ms.
    P1 = dlmread(fullfile(dataPath, 'Positions_1.txt'));
    %P1 = P1(1:4:end,:); % fix a bug in the data - sample written every 1ms but data actually updated only every 4ms.
    T0 = dlmread(fullfile(dataPath, 'Timestamps_0.txt'));
    %T0 = T0(1:4:end,:); % fix a bug in the data - sample written every 1ms but data actually updated only every 4ms.
catch e
    fprintf(1,'Error:\n%s',e.message);
    return
end
%T0 = T0(1:5:end,:);

T0s = T0(:, 4)*3600 + T0(:, 5)*60 + T0(:, 6);
T0s_d = T0s(2:end) - T0s(1:end-1);
T_step = trimmean(T0s_d, 10)*1000;


%endinds = length(T0s_d);

%startind = 1;
%for partind=1:length(endinds)
    %lastind = endinds(end); %partind)
    
    try
        v0 = (P0(2:end,:) - P0(1:end-1,:))./T0s_d;
        v1 = (P1(2:end,:) - P1(1:end-1,:))./T0s_d;
    catch e
        fprintf(1,'Error:\n%s',e.message);
        return
    end
 
    windowsize_ms = 100; % TEMP: currently arbitrary window-size
    windowsize_steps = windowsize_ms/T_step;
%     gauss_w = gausswin(windowsize_steps); 
%     gauss_w = gauss_w / sum(gauss_w);
%     smooth_v0 = filter(gauss_w,1,v0);
%     smooth_v1 = filter(gauss_w,1,v1);
    smooth_v0 = smoothdata(v0, 'gaussian', windowsize_steps);
	smooth_v1 = smoothdata(v1, 'gaussian', windowsize_steps);    

    %cvv(v0,v1);
    %cvv(smooth_v0, smooth_v1);
    
    maxlag_ms = 750; %500; %1000;
    lagstep_ms = 10;
    lagstep = round(lagstep_ms/T_step);
    maxlag = round(maxlag_ms/T_step);
    
%     windowsize_ms = 100; % TEMP: currently arbitrary window-size
%     windowsize_steps = windowsize_ms/T_step
%     gauss_w = gausswin(windowsize_steps); 
%     gauss_w = gauss_w / sum(gauss_w);
    for lag=-maxlag:lagstep:maxlag
%        cvv01_lagged = [cvv01_lagged; filter(gauss_w,1,cvv(smooth_v0(maxlag+1+lag:end-maxlag+lag,:), smooth_v1(maxlag+1:end-maxlag,:)))'];
        cvv01_lagged = [cvv01_lagged; cvv(smooth_v0(maxlag+1+lag:end-maxlag+lag,:), smooth_v1(maxlag+1:end-maxlag,:))'];
    end
    
    %startind = lastind+1
%end

cvv_windowsize_ms = 5000; %10000; %<-- Inbar 29.5.19 % 2000; %5000; %<-- Lee  10000; %5000; % TEMP: currently arbitrary window-size
cvv_windowsize_steps = cvv_windowsize_ms/T_step;
%cvv01_lagged = smoothdata(cvv01_lagged, 1, 'gaussian', 100);
cvv01_lagged = smoothdata(cvv01_lagged, 2, 'gaussian', cvv_windowsize_steps); %1000);

maxx = size(cvv01_lagged,2)+1;

figure, set(gcf, 'Position', get(0, 'Screensize'));
subplot(2,1,1)
imagesc(cvv01_lagged(end:-1:1,:));
title({subjsStr, 'Lagged CVV (red: sync periods) '})

T_pause_thresh = 0.1;
endinds = find(T0s_d > T_pause_thresh)-maxlag;
endinds(end+1) = size(cvv01_lagged, 2);

colorbar;
for endind=[endinds]
    line([endind endind], [0 size(cvv01_lagged,1)+1], 'Color','black', 'LineWidth',2)
end

numlags = size(cvv01_lagged,1);
zerolag_y = round((numlags+1)/2);
line([0 size(cvv01_lagged,2)+1], [zerolag_y zerolag_y], 'Color','white', 'LineWidth',1)
yticks([1 zerolag_y numlags]) %yticks([1 maxlag+1 2*maxlag+1])
yticklabels({strcat('lag = +', num2str(maxlag_ms)),'lag = 0',strcat('lag = -', num2str(maxlag_ms))})
caxis([-1 1])

%[m,i] = max(cvv01_lagged);
%[m,i] = max(abs(cvv01_lagged));
%subplot(2,2,4), plot(i)

cvv_thresh = 0.35; %0.4; % <-- Inbar 29.5.19 0.35; %<-- Lee  %0.4; %0.3;

hold on
cvvhigh = zeros(1, length(cvv01_lagged));
cvvmaxi = zeros(1, length(cvv01_lagged));

lagfactor =  0.5 / zerolag_y; %0.5 / zerolag_y; %0.1 / zerolag_y; %prioritize sync that is closer to zero-lag over farther away sync patterns
%lagvec = [-(numlags-1)/2:0 -1:-1:-(numlags-1)/2]';
lagvec = -1*abs([0:numlags-1]'/2 - [numlags-1:-1:0]'/2);
lagmat = repmat(lagvec, 1, size(cvv01_lagged,2));
lagfactormat = lagmat*lagfactor;

[cvvabsmax,cvvabsmaxi] = max(abs(cvv01_lagged(end:-1:1,:)) + 0.1*cvv01_lagged(end:-1:1,:) + lagfactormat); % positive/negative sync gets 1.1/0.9 more weight
cvvabsmax = cvvabsmax / 1.2;
cvvabshigh = (cvvabsmax > cvv_thresh) & ~cvvhigh;
scatter(find(cvvabshigh>0), cvvabsmaxi(cvvabshigh), cvvabsmax(cvvabshigh).^2*300, '.', 'red')
cvvhigh = cvvhigh | cvvabshigh;
cvvmaxi = cvvmaxi + cvvabsmaxi.*cvvabshigh;

lagfactormat = lagmat*lagfactor/2;

%[cvvposmax,cvvposmaxi] = max(cvv01_lagged(end:-1:1,:));
[cvvposmax,cvvposmaxi] = max(cvv01_lagged(end:-1:1,:) + lagfactormat);
cvvposhigh = (cvvposmax > cvv_thresh) & ~cvvhigh;
scatter(find(cvvposhigh>0), cvvposmaxi(cvvposhigh), cvvposmax(cvvposhigh).^2*200, '.', 'red')
cvvhigh = cvvhigh | cvvposhigh;
cvvmaxi = cvvmaxi + cvvposmaxi.*cvvposhigh;

%[cvvnegmax,cvvnegmaxi] = max(-1*cvv01_lagged(end:-1:1,:));
[cvvnegmax,cvvnegmaxi] = max(-1*cvv01_lagged(end:-1:1,:) + lagfactormat);
cvvneghigh = (cvvnegmax - cvvposmax > cvv_thresh) & ~cvvhigh;
scatter(find(cvvneghigh>0), cvvnegmaxi(cvvneghigh), cvvnegmax(cvvneghigh).^2*200, '.', 'red')
cvvhigh = cvvhigh | cvvneghigh;
cvvmaxi = cvvmaxi + cvvnegmaxi.*cvvneghigh;

%subplot(2,2,4), scatter(find(m>0.2), i(m>0.2), m(m>0.2).^2*500, '.')
%ylim([1 size(cvv01_lagged,1)+1])
%xlim([0 maxx])
% for endind=[endinds]
%     line([endind endind], [0 size(cvv01_lagged,1)+1], 'Color','black', 'LineWidth',2)
% end

% subplot(2,2,2), plot(m)
% xlim([0 maxx])
% for endind=[endinds]
%     line([endind endind], [-1 1], 'Color','black', 'LineWidth',2)
% end


perfectsynclag_ms = 30; %50; % ============ LAG THRESHOLD ===============
perfectsynclag_step = round(perfectsynclag_ms/lagstep_ms); %/T_step);
line([0 size(cvv01_lagged,2)+1], [zerolag_y-perfectsynclag_step zerolag_y-perfectsynclag_step], 'Color','white', 'LineWidth',1, 'LineStyle','--');
line([0 size(cvv01_lagged,2)+1], [zerolag_y+perfectsynclag_step zerolag_y+perfectsynclag_step], 'Color','white', 'LineWidth',1, 'LineStyle','--');

subplot(2,1,2)
colorbar
xlim([0 maxx])
ylim([0 2.5])
title({subjsStr, 'Block-wise statistics'})
grid on
for endind=[endinds]
    line([endind endind], [0 2.5], 'Color','black', 'LineWidth',2)
end


% Andrey: Calculate block part positions 
iStart = 1;
posArray = nan(2, (length(endinds) * numParts));
posArrayRnd = 0;
for partind=1:length(endinds)
    % Block Start and End indices
    if (partind > 1), iStart = endinds(partind - 1) + 1; end
    iEnd = endinds(partind);
    
    % Divide each block into parts
    blLen = iEnd - iStart + 1;  % Total block length
    blLen = blLen - mod(blLen, numParts);
    ptLen = blLen / numParts;
    
    posArrayRnd = posArrayRnd + 1;
    posArrayInd = [...
        ((posArrayRnd -1) * numParts) + 1, ...
        (posArrayRnd * numParts)];
        
    posArray(1, posArrayInd(1):posArrayInd(2)) = iStart:ptLen:(iStart + blLen - 1);
    posArray(2, posArrayInd(1):posArrayInd(2)) = ((iStart + ptLen):ptLen:(iStart + blLen + ptLen - 1)) - 1;
    
    % line([endind endind], [0 2.5], 'Color','black', 'LineWidth',2)
end

% Draw dashed lines to mark parts
for partind=0:size(posArray, 2) 
    if (partind == 0)
        xPos = posArray(1, 1);
    else
        xPos = posArray(2, partind);
    end
    
    line([xPos xPos], [0 2.5], 'Color','black', 'LineWidth', 1, 'LineStyle', '--')
end

%startind = 1;
ptsNums = 1:size(posArray, 2);
ptsNums(2, :) = ceil(ptsNums(1, :) ./ numParts);
ptsNums(3, :) = mod(ptsNums(1, :), numParts);
ptsNums(3, (ptsNums(3, :) == 0)) = numParts;

partNum = {};
%for partind=1:length(endinds)
for partind=1:size(posArray, 2)
    
    startind = posArray(1, partind);
    lastind = posArray(2, partind);
    
    %p0 = P0(startind:lastind,:);
    %p1 = P1(startind:lastind,:);
    
    cvvhighpart = sum(cvvhigh(startind:lastind)) / (lastind-startind+1);
    %bar((startind+lastind)/2, cvvhighpart, 'green')
    l1 = line([(lastind+startind)/2 (lastind+startind)/2], [0 cvvhighpart], 'Color','blue', 'LineWidth',5)
    allsync = [allsync; cvvhighpart];
    
    cvvmaxi_part = cvvmaxi(startind:lastind);
    cvvhighi_part = cvvmaxi_part(cvvhigh(startind:lastind));
    
    %perfectsyncpart = sum(abs(cvvhighi_part - (maxlag+1)) <= perfectsynclag_step) / (lastind-startind+1);
    perfectsyncpart = sum(abs(cvvhighi_part - zerolag_y) <= perfectsynclag_step) / (lastind-startind+1);
    l2 = line([(lastind+startind)/2 (lastind+startind)/2]-250, [0 perfectsyncpart], 'Color','green', 'LineWidth',5)
    perfectsync = [perfectsync; perfectsyncpart];
    
    %laggedsyncpart = sum(abs(cvvhighi_part - (maxlag+1)) > perfectsynclag_step) / (lastind-startind+1);
    laggedsyncpart = sum(abs(cvvhighi_part - zerolag_y) > perfectsynclag_step) / (lastind-startind+1);
    l3 = line([(lastind+startind)/2 (lastind+startind)/2]+250, [0 laggedsyncpart], 'Color','red', 'LineWidth',5)
    laggedsync = [laggedsync; laggedsyncpart];
    
    leader1part = sum((cvvhighi_part - zerolag_y) > perfectsynclag_step) / (lastind-startind+1)
    leader0part = sum((cvvhighi_part - zerolag_y) < -perfectsynclag_step) / (lastind-startind+1)
    l = line([(lastind+startind)/2-250 (lastind+startind)/2+750], [1.5 1.5], 'Color','black', 'LineWidth',1)
    l4 = line([(lastind+startind)/2 (lastind+startind)/2], [1.5+leader0part/2 1.5], 'Color','black', 'LineWidth',15)
    l5 = line([(lastind+startind)/2 (lastind+startind)/2]+500, [1.5-leader1part/2 1.5], 'Color','black', 'LineWidth',15)
    leader1ratio = [leader1ratio; leader1part];
    leader0ratio = [leader0ratio; leader0part];
    
    partNum{end+1} = ['bl' num2str(ptsNums(2, partind)) '_pt' num2str(ptsNums(3, partind))];
    
    startind = lastind+1;
end

legend([l1(1), l2(1), l3(1)], 'Total sync', 'Together (zero-lag)', 'Leader-Follower');
%legend('\color{green} %together', '\color{blue} %similar', '\color{red} %leader-follower', 'Location','northeast')


resFileName = strcat('Result__', subjsStr, '__', date);
saveas(gcf, fullfile(dataPath, [resFileName '.jpg']), 'jpeg');
%saveas(gcf,strcat('Result__', subjsStr, '__', date, '.pdf'), 'pdf');
save(fullfile(dataPath, strcat('Workspace__', subjsStr, '__', date)));

% Andrey: Save table in slightly clearer format
%T = table(allsync, perfectsync, laggedsync, leader1ratio, leader0ratio, 'RowNames',partNum);

dArray = [...
    allsync, ...
    perfectsync, ...
    laggedsync, ...
    leader1ratio, ...
    leader0ratio];

T = array2table([...
    allsync, ...
    perfectsync, ...
    laggedsync, ...
    leader1ratio, ...
    leader0ratio], ...
    'VariableNames', {...
        'allsync', ...
        'perfectsync', ...
        'laggedsync', ...
        'leader1ratio', ...
        'leader0ratio'});

T = [cell2table(partNum', 'VariableNames', {'Part'}), T];

writetable(T, fullfile(dataPath, strcat(resFileName, '.xlsx')), 'FileType','spreadsheet'); %'Delimiter','tab'); %, 'FileType','spreadsheet') 

% cd('D:\Rotem\OneDrive\Work\HaifaUniversity\Matlab\MotionSync Inbar\New 29.5.19');
close(gcf)
end

% 
% % P1_free = P1(1:4:last_free, :);
% % P1_sync = P1(last_free+1:4:end, :);
% % P0_free = P0(1:4:last_free, :);
% % P0_sync = P0(last_free+1:4:end, :);
% P1_free = P1(1:12:last_free, :);
% P1_sync = P1(last_free+1:12:end, :);
% P0_free = P0(1:12:last_free, :);
% P0_sync = P0(last_free+1:12:end, :);
% 
% P0_free_speed = sqrt(power(P0_free(2:end,1) - P0_free(1:end-1,1),2) + power(P0_free(2:end,2) - P0_free(1:end-1,2),2) + power(P0_free(2:end,3) - P0_free(1:end-1,3),2));
% % P0_free_speed_0 = find(P0_free_speed == 0);
% % P0_free_speed(P0_free_speed_0) = P0_free_speed(P0_free_speed_0 - 1);
% P0_free_speed = smooth(P0_free_speed, 7);
% 
% P0_sync_speed = sqrt(power(P0_sync(2:end,1) - P0_sync(1:end-1,1),2) + power(P0_sync(2:end,2) - P0_sync(1:end-1,2),2) + power(P0_sync(2:end,3) - P0_sync(1:end-1,3),2));
% % P0_sync_speed_0 = find(P0_sync_speed == 0);
% % P0_sync_speed(P0_sync_speed_0) = P0_sync_speed(P0_sync_speed_0 - 1);
% P0_sync_speed = smooth(P0_sync_speed, 7);
% 
% P1_free_speed = sqrt(power(P1_free(2:end,1) - P1_free(1:end-1,1),2) + power(P1_free(2:end,2) - P1_free(1:end-1,2),2) + power(P1_free(2:end,3) - P1_free(1:end-1,3),2));
% % P1_free_speed_0 = find(P1_free_speed == 0);
% % P1_free_speed(P1_free_speed_0) = P1_free_speed(P1_free_speed_0 - 1);
% P1_free_speed = smooth(P1_free_speed, 7);
% 
% P1_sync_speed = sqrt(power(P1_sync(2:end,1) - P1_sync(1:end-1,1),2) + power(P1_sync(2:end,2) - P1_sync(1:end-1,2),2) + power(P1_sync(2:end,3) - P1_sync(1:end-1,3),2));
% % P1_sync_speed_0 = find(P1_sync_speed == 0);
% % P1_sync_speed(P1_sync_speed_0) = P1_sync_speed(P1_sync_speed_0 - 1);
% P1_sync_speed = smooth(P1_sync_speed, 7);
% 
% figure
% 
% cc_lag = 35;
% subplot(4,2,1)
% cc_sync = crosscorr(P0_sync_speed, P1_sync_speed, cc_lag);
% crosscorr(P0_sync_speed, P1_sync_speed, cc_lag);
% title(strcat(subjsStr, ' - ', condStr, ', sync')), ylim([-0.6 0.6]), xlim([-cc_lag cc_lag]);
% subplot(4,2,2)
% cc_free = crosscorr(P0_free_speed, P1_free_speed, cc_lag);
% crosscorr(P0_free_speed, P1_free_speed, cc_lag);
% title(strcat(subjsStr, ' - ', condStr, ', free')), ylim([-0.6 0.6]), xlim([-cc_lag cc_lag]);
% 
% subplot(4,2,3)
% scatter(P0_sync_speed, P1_sync_speed)
% title(strcat(subjsStr, ' - ', condStr, ', sync'))
% ylim([0 40]);
% xlim([0 40]);
% subplot(4,2,4)
% scatter(P0_free_speed, P1_free_speed)
% title(strcat(subjsStr, ' - ', condStr, ', free'))
% ylim([0 40]);
% xlim([0 40]);
% 
% subplot(4,2,5)
% plot([P0_sync_speed P1_sync_speed]), title(strcat(subjsStr, ' - ', condStr, ', sync'))
% ylim([0 40]);
% subplot(4,2,6)
% plot([P0_free_speed P1_free_speed]), title(strcat(subjsStr, ' - ', condStr, ', free'))
% ylim([0 40]);
% 
% cc_max=[]; l=5; d=200; tf=[1:d:length(P0_sync_speed)-d]; for t=tf,cc_max=[cc_max max(crosscorr(P0_sync_speed(t:t+d), P1_sync_speed(t:t+d), l))]; end; 
% subplot(4,2,7), bar(cc_max), title(strcat(subjsStr, ' - ', condStr, ', sync, d=200'))
% cc_max=[]; l=5; d=200; tf=[1:d:length(P0_free_speed)-d]; for t=tf,cc_max=[cc_max max(crosscorr(P0_free_speed(t:t+d), P1_free_speed(t:t+d), l))]; end; 
% subplot(4,2,8), bar(cc_max), title(strcat(subjsStr, ' - ', condStr, ', free, d=200'))
% 
% 
% end