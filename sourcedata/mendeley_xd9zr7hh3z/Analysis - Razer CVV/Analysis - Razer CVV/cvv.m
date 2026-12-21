function cvv01 = cvv(v0, v1)

    dot01 = dot(v0,v1,2); %nthroot(sum((v0.*v1).^9,2),9);
    %dot01 = nthroot(sum((v0.*v1).^2,2),2);
    norm0 = sqrt(sum(v0.^2, 2));
    norm1 = sqrt(sum(v1.^2, 2));
    
    cvv01 = dot01./(norm0.*norm1);
    
    %figure, plot(cvv01);
end