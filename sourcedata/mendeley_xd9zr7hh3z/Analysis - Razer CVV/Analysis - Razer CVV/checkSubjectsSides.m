function [side_0, side_1] = checkSubjectsSides(subjsStr)

side_0 = "";
side_1 = "";

set(0,'DefaultTextInterpreter','none')

%dataPath = strcat('C:\Users\suser\OneDrive\Lab\MotionSyncExperiment\subject_', subjsStr);
try
    dataPath = strcat('D:\Rotem\OneDrive\Work\HaifaUniversity\Inbar\Data 28.5.19\Razer\', subjsStr);
    cd(dataPath);
% catch
%     try
%         dataPath = strcat('D:\Rotem\OneDrive\Work\HaifaUniversity\Lee\FixedData\RAZER\full_data_pairs_fixed\', strcat(subjsStr, '\session2_', condStr, '\razer'));
%         cd(dataPath);
catch e
    fprintf(1,'Error:\n%s',e.message);
    return;
end
%end


try
    P0 = dlmread('Positions_0.txt');
    P1 = dlmread('Positions_1.txt');
    T0 = dlmread('Timestamps_0.txt');
catch e
    fprintf(1,'Error:\n%s',e.message);
    return
end

%subjnums = strsplit(subjsStr, '_');

m0 = mean(P0(:,1))
m1 = mean(P1(:,1))
if m0 < m1
    side_0 = "Right";
    side_1 = "Left";
else
    side_0 = "Left";
    side_1 = "Right";
end

if abs(m0-m1) < max(std(P0(:,1)), std(P1(:,1)))
    warning(strcat('Difference between the sides is not large enough: mean_0 = ', num2str(m0), ' , mean_1 = ', num2str(m1))); 
end

resFileName = strcat('SubjectSides__', subjsStr, '__', date);

T = table(side_0, side_1)
writetable(T, strcat(resFileName, '.xlsx'), 'FileType','spreadsheet'); 

cd('D:\Rotem\OneDrive\Work\HaifaUniversity\Matlab\MotionSync Inbar\New 29.5.19');

end
