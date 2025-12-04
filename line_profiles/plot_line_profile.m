%starting input file is an excel spreadsheet with "plot profile" data copy
%and pasted from ImageJ where every other column is the line profile
%intensities of one sensory ending

%import intensity values
%change .xlsx string to whatever file you want to analyze
intensity_sheet = readcell('pyt115to25_profiles_all.xlsx');
yval_inds = 2:2:length(intensity_sheet);
intensities = intensity_sheet(:,yval_inds);

%make x axis
num_points = 30; % Number of points in normalized space
common_x = linspace(0, 1, num_points); % Normalized axis from 0 to 1

norm_to_30_points=[];

%loop through all sensory endings and interpolate the intensities to a 30
%point x axis
for i=1:width(intensities)
    ind = cellfun(@isnumeric,intensities(:,i));
    v = cell2mat((intensities(ind,i)));
    x = 1:length(v);
    % Normalize original x-axes to range [0,1]
    x_norm = (x - min(x)) / (max(x) - min(x));
    vq = interp1(x_norm, v, common_x, 'linear');
    norm_to_30_points = [norm_to_30_points,vq'];
end

%generate a plot of all line profiles (not used in Harris, Dutta, et al)
figure;hold on;
plot(norm_to_30_points);

%plot average trace with SEM shading
average_trace = mean(norm_to_30_points,2);
figure;hold on;
plot(average_trace);

std_trace = std(norm_to_30_points');
sem_trace = std_trace/sqrt(size(norm_to_30_points,2));

figure; hold on;
boundedline((1:30),average_trace(1:30),sem_trace(1:30),'k','alpha','transparency',.1);