function analyzeSyncMotionAll()
    OrgPath = pwd;
    %addpath(OrgPath);
    
    DataPath = fullfile(OrgPath, 'RazerData');
    
    MyFolderInfo = dir(DataPath); 
    %MyFolderInfo = MyFolderInfo(~cellfun('isempty', {MyFolderInfo.date}));
    
    x = cellfun(@(x, y) (~isempty(regexp(x, '\w+', 'once'))) && (y), {MyFolderInfo.name}, {MyFolderInfo.isdir});
    MyFolderInfo = MyFolderInfo(x);

%     cd(DataPath);
   
    subjstr_arr = [];
    allsync_arr = [];
    perfectsync_arr = [];
    laggedsync_arr = [];
    
    leader1_arr = [];
    leader0_arr = [];

    outComb = struct([]);
    outCnt = 0;
    
    for folder = MyFolderInfo'
%         folder = MyFolderInfo(i);
        if (folder.isdir)
            subjsStr = folder.name;
            %subjnums = strsplit(subjsStr, '-');
            %if (length(subjnums) == 2 && str2num(subjnums{1}) && str2num(subjnums{1}))
%                 [cvv01_lagged, allsync_real, perfectsync_real, laggedsync_real, leader1ratio_real, leader0ratio_real] = analyzeSyncMotion(subjsStr, 'real');
%                 if (length(allsync_real) == 2) %5)
%                     subjstr_real_arr = [subjstr_real_arr; string(subjsStr)];             
%                     allsync_real_arr(end+1,:) = allsync_real;
%                     perfectsync_real_arr(end+1,:) = perfectsync_real;
%                     laggedsync_real_arr(end+1,:) = laggedsync_real;
%                     leader1_real_arr(end+1,:) = leader1ratio_real;
%                     leader0_real_arr(end+1,:) = leader0ratio_real;
%                 else
%                     disp('ERROR: illegal number of blocks!');
%                     disp(strcat(num2str(length(allsync_real)), ' blocks for subjects: ', subjsStr)); 
%                 end
                try
                    [cvv01_lagged, allsync, perfectsync, laggedsync, leader1ratio, leader0ratio] = analyzeSyncMotion(subjsStr, folder.folder);
                catch e
                    disp(['Failed to calculate CVV for pair "' subjsStr '": ' e.message]);
                end
                
                if (length(allsync) == 3)
                    % workaround for runs without the last back-to-back block (e.g. Noya's "Trial *" sessions)
                    allsync = [allsync; -1]
                    perfectsync = [perfectsync;-1]
                    laggedsync=[laggedsync;-1]
                    leader1ratio=[leader1ratio;-1]
                    leader0ratio=[leader0ratio;-1]
                end
                
                if (length(allsync) == 4)
                    subjstr_arr = [subjstr_arr; string(subjsStr)];     
                    allsync_arr(end+1,:) = allsync;
                    perfectsync_arr(end+1,:) = perfectsync;
                    laggedsync_arr(end+1,:) = laggedsync;
                    leader1_arr(end+1,:) = leader1ratio;
                    leader0_arr(end+1,:) = leader0ratio;
                else
                    if (length(allsync) == 5)
                        subjstr_arr = [subjstr_arr; string(subjsStr)];     
                        allsync_arr(end+1,:) = allsync(2:end);
                        perfectsync_arr(end+1,:) = perfectsync(2:end);
                        laggedsync_arr(end+1,:) = laggedsync(2:end);
                        leader1_arr(end+1,:) = leader1ratio(2:end);
                        leader0_arr(end+1,:) = leader0ratio(2:end);
                    else
                        disp('ERROR: illegal number of blocks!');
                        disp(strcat(num2str(length(allsync)), ' blocks for subjects: ', subjsStr)); 
                    end
                end
        end
    end
    
%     if (exist('dataPathStr', 'var')) cd(dataPathStr); end
    
    T = table(subjstr_arr, ...
                     allsync_arr(:,1), allsync_arr(:,2), allsync_arr(:,3), allsync_arr(:,4), ...
                     perfectsync_arr(:,1), perfectsync_arr(:,2), perfectsync_arr(:,3), perfectsync_arr(:,4), ...
                     laggedsync_arr(:,1), laggedsync_arr(:,2), laggedsync_arr(:,3), laggedsync_arr(:,4), ...
                     leader0_arr(:,1), leader0_arr(:,2), leader0_arr(:,3), leader0_arr(:,4), ...
                     leader1_arr(:,1), leader1_arr(:,2), leader1_arr(:,3), leader1_arr(:,4));     
    T.Properties.VariableNames = {'Subjects' ...
                                                       'B2B1__AllSync' 'Free__AllSync' 'Sync__AllSync' 'B2B2__AllSync' ...
                                                       'B2B1__PerfectSync' 'Free__PerfectSync' 'Sync__PerfectSync' 'B2B2__PerfectSync' ...
                                                       'B2B1__LaggedSync' 'Free__LaggedSync' 'Sync__LaggedSync' 'B2B2__LaggedSync' ...
                                                       'B2B1__Leader0' 'Free__Leader0' 'Sync__Leader0' 'B2B2__Leader0' ... 
                                                       'B2B1__Leader1' 'Free__Leader1' 'Sync__Leader1' 'B2B2__Leader1'};
    writetable(T, fullfile(DataPath, strcat('Results__', date, '.xlsx')), 'FileType','spreadsheet');

    outCnt = outCnt + 1;
    outComb(outCnt).SubjStr = folder.name;
    outComb(outCnt).Res = table2struct(T);
    
    cd(OrgPath);
                                                   
%     T = table(subjstr_real_arr, allsync_real_arr(:,1), allsync_real_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Real_AllSync__', date, '.xlsx'), 'FileType','spreadsheet');
%     T = table(subjstr_sham_arr, allsync_sham_arr(:,1), allsync_sham_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Sham_AllSync__', date, '.xlsx'), 'FileType','spreadsheet');
%     
%     T = table(subjstr_real_arr, perfectsync_real_arr(:,1), perfectsync_real_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Real_PerfectSync__', date, '.xlsx'), 'FileType','spreadsheet');
%     T = table(subjstr_sham_arr, perfectsync_sham_arr(:,1), perfectsync_sham_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Sham_PerfectSync__', date, '.xlsx'), 'FileType','spreadsheet');
% 
%     T = table(subjstr_real_arr, laggedsync_real_arr(:,1), laggedsync_real_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Real_LaggedSync__', date, '.xlsx'), 'FileType','spreadsheet');
%     T = table(subjstr_sham_arr, laggedsync_sham_arr(:,1), laggedsync_sham_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Sham_LaggedSync__', date, '.xlsx'), 'FileType','spreadsheet');
%     
%     T = table(subjstr_real_arr, leader1_real_arr(:,1), leader1_real_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Real_Leader1__', date, '.xlsx'), 'FileType','spreadsheet');
%     T = table(subjstr_sham_arr, leader1_sham_arr(:,1), leader1_sham_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Sham_Leader1__', date, '.xlsx'), 'FileType','spreadsheet');
%     
%     T = table(subjstr_real_arr, leader0_real_arr(:,1), leader0_real_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Real_Leader0__', date, '.xlsx'), 'FileType','spreadsheet');
%     T = table(subjstr_sham_arr, leader0_sham_arr(:,1), leader0_sham_arr(:,2));
%     T.Properties.VariableNames = {'Subjects' 'Free' 'Sync'};
%     writetable(T, strcat('Results_Sham_Leader0__', date, '.xlsx'), 'FileType','spreadsheet');
%     

end