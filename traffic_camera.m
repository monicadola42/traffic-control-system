clc;
clear;
close all;

cam = webcam;

while true
    
    frame = snapshot(cam);
    
    gray = rgb2gray(frame);
    gray = medfilt2(gray,[3 3]);
    
    edges = edge(gray,'Canny');
    
    se = strel('rectangle',[5 5]);
    dilated = imdilate(edges,se);
    
    clean = bwareaopen(dilated,300);
    
    cc = bwconncomp(clean);
    stats = regionprops(cc,'BoundingBox','Area','Centroid');
    
    [h,w,~] = size(frame);
    
    % Lane boundaries
    lane1_end = w/3;
    lane2_end = 2*w/3;
    
    lane1 = 0;
    lane2 = 0;
    lane3 = 0;
    
    imshow(frame);
    hold on;
    
    % Draw lane lines
    line([lane1_end lane1_end],[0 h],'Color','y','LineWidth',2);
    line([lane2_end lane2_end],[0 h],'Color','y','LineWidth',2);
    
    for i = 1:length(stats)
        
        if stats(i).Area > 1500
            
            bbox = stats(i).BoundingBox;
            centroid = stats(i).Centroid;
            
            rectangle('Position',bbox,'EdgeColor','r','LineWidth',2);
            
            % Lane classification
            if centroid(1) < lane1_end
                lane1 = lane1 + 1;
            elseif centroid(1) < lane2_end
                lane2 = lane2 + 1;
            else
                lane3 = lane3 + 1;
            end
            
        end
        
    end
    
    hold off;
    
    % Traffic logic
    max_lane = max([lane1 lane2 lane3]);
    
    if max_lane > 15
        green_time = 60;
    elseif max_lane > 7
        green_time = 40;
    else
        green_time = 20;
    end
    
    title(['Lane1: ',num2str(lane1), ...
           '  Lane2: ',num2str(lane2), ...
           '  Lane3: ',num2str(lane3), ...
           '  | Green Time: ',num2str(green_time),' sec'])
    
    pause(0.5)
    
end