function checkSubjectSidesAll(dataPathStr)
    cd(dataPathStr)
    MyFolderInfo = dir; 
    MyFolderInfo = MyFolderInfo(~cellfun('isempty', {MyFolderInfo.date}));
    
%cd('D:\Rotem\OneDrive\Work\HaifaUniversity\Inbar\Data 28.5.19\Razer');
    
side_subject_0 = [];
side_subject_1 = [];
subjects = [];

for i = 1:length(MyFolderInfo)
    folder = MyFolderInfo(i);
    if (folder.isdir)
        subjsStr = folder.name;
        %subjnums = strsplit(subjsStr, '_');
        %if length(subjnums) == 3

        [side_0, side_1] = checkSubjectsSides(subjsStr);
        if side_0 ~= ""
            subjects = [subjects; string(subjsStr)];
            side_subject_0 = [side_subject_0; side_0];
            side_subject_1 = [side_subject_1; side_1];
        end
    end
end

cd(dataPathStr);

T = table(subjects, side_subject_0, side_subject_1)
writetable(T, strcat('SubjectSides__', date, '.xlsx'), 'FileType','spreadsheet'); 
    
end