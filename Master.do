	/*--------------------------------------------------------------------------
			Master file for effect of education on growth
			
			Author: Reza Johai 99203036
			
	--------------------------------------------------------------------------*/
	clear all
	macro def wdir "F:\رضا\اقتصاد\اقتصاد اجتماعی\پروژه\اثر آموزش بر رشد اقتصادی\"
	macro def ddir "F:\رضا\اقتصاد\اقتصاد اجتماعی\پروژه\اثر آموزش بر رشد اقتصادی\"

	cd "${wdir}"
	
	// Cleaning
	//use "clean\cleaned",clear
	do "clean\Cleaning"
	
	// Describe the data
	//use "Descriptive\descriptive"  	
	do "Descriptive\descriptive"
		
	// Regression
	//use "regression\regression
	do "regression\regression"
