function [RECEIVER_1,ERROR_COUNT] = ERROR_AND_ASSIGNMENT(bin_2,u2,RECEIVER_1,Rb,ERROR_COUNT,i)

     for k=1:1:Rb
       if( bin_2(k)~= u2(k))
          ERROR_COUNT=ERROR_COUNT+1;
       end
       RECEIVER_1(Rb*(i-1)+k)=bin_2(k);
       
     end
end