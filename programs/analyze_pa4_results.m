% analyze_pa4_results.m
%author: luiza
% This script automates the results section of the report
% 1. Runs pa4.m for all debug and unknown datasets.
% 2. Analyzes the debug results against the provided solution files.
% 3. Tabulates the unknown results for the report.

clear; clc; close all;
currentDir = fileparts(mfilename('fullpath'));
addpath(genpath(fullfile(currentDir, '..')));

fprintf('--- PA4 Result Analysis ---\n\n');

%% --- CONFIGURATION ---
my_output_dir = fullfile(currentDir, '..', 'output');
provided_output_dir = fullfile(currentDir, '..', '2025_pa345_student_data', '2025 PA345 Student Data');

debug_datasets = {'A', 'B', 'C', 'D', 'E', 'F'};
unknown_datasets_pa4 = {'G', 'H', 'J', 'K'}; 

%% === PART 1: Run PA4 ===
% (You can comment this out if you already ran them manually)
fprintf('Running PA4 for all datasets...\n');
for i = 1:length(debug_datasets)
    pa4('Debug', debug_datasets{i});
end
for i = 1:length(unknown_datasets_pa4)
    pa4('Unknown', unknown_datasets_pa4{i});
end

%% === PART 2: Analyze PA4 Debug Results ===
fprintf('\n=== PA4 Debug Results (Against Ground Truth) ===\n');
fprintf('| Dataset | RMSE s_k (Registered) | RMSE c_k (Closest Mesh) |\n');
fprintf('|:-------:|:---------------------:|:-----------------------:|\n');

for i = 1:length(debug_datasets)
    dataset = debug_datasets{i};
    my_file = fullfile(my_output_dir, sprintf('PA4-%s-Debug-Output.txt', dataset));
    % Note: Answer file naming might vary (Answer.txt vs Output.txt)
    provided_file = fullfile(provided_output_dir, sprintf('PA4-%s-Debug-Answer.txt', dataset));
    
    if exist(my_file, 'file') && exist(provided_file, 'file')
        my_data = read_output_file(my_file);
        gt_data = read_output_file(provided_file);
        
        % Columns: 1-3=s_k, 4-6=c_k
        rmse_s = sqrt(mean(sum((my_data(:,1:3) - gt_data(:,1:3)).^2, 2)));
        rmse_c = sqrt(mean(sum((my_data(:,4:6) - gt_data(:,4:6)).^2, 2)));
        
        fprintf('|    %s    |       %.4f mm      |       %.4f mm       |\n', dataset, rmse_s, rmse_c);
    else
        fprintf('|    %s    |    [File Missing]    |    [File Missing]     |\n', dataset);
    end
end

%% === PART 3: Tabulate PA4 Unknown Results ===
fprintf('\n=== PA4 Unknown Dataset Results (Sample Frames) ===\n');
frames = [1, 10, 20];
fprintf('| Dataset | Frame |   s_x   |   s_y   |   s_z   | Error |\n');
fprintf('|:-------:|:-----:|:-------:|:-------:|:-------:|:-----:|\n');

for i = 1:length(unknown_datasets_pa4)
    dataset = unknown_datasets_pa4{i};
    my_file = fullfile(my_output_dir, sprintf('PA4-%s-Unknown-Output.txt', dataset));
    
    if exist(my_file, 'file')
        data = read_output_file(my_file);
        for f = frames
            if f <= size(data, 1)
                row = data(f, :);
                % row(1:3) is s_k, row(7) is error magnitude
                fprintf('|    %s    |  %3d  | %7.2f | %7.2f | %7.2f | %5.2f |\n', ...
                    dataset, f, row(1), row(2), row(3), row(7));
            end
        end
    end
end

%% --- Helper ---
function data = read_output_file(filename)
    fid = fopen(filename, 'r');
    if fid == -1, data=[]; return; end
    try
        fgetl(fid); % Skip header
        data = cell2mat(textscan(fid, '%f %f %f %f %f %f %f', 'Delimiter', ','));
        fclose(fid);
    catch
        fclose(fid); data=[];
    end
end