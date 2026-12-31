options obs=100; /* cap input rows for the captured run */
libname path ".";
/* small stand-in for the Compustat annual fundamentals table (funda) */
data path.funda;
array v(*) ibc dpc txdc esubc xidoc mii cshpri capx ib dp dvp txt pi do epsfx epsfi epspx epspi
  esub xi xido xint xlr nopi oiadp oibdp sale cogs xsga xpr xrd capxv csho ceq ceqt ceql at dpact
  icapt ppent act lct pstkl dltt dlc reuna acominc seqo re rea dv rect che invt xad ibadj dvc aco
  gdwl intan ao ivaeq ivao ppegt lt txditc lo mib pstk seq cshfd tstkn;
do i=1 to 20;
  do j=1 to dim(v);
    v(j)=100+j*10+mod(i*j,17)*5;
  end;
  ajex=1+0.05*mod(i,3);
  output;
end;
drop i j;
run;
