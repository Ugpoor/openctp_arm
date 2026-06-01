%module(directors="1") thostmduserapi
%{
#include "ThostFtdcMdApi.h"
#include <codecvt>
#include <locale>
#include <vector>
#include <string>
using namespace std;
%}

%feature("director") CThostFtdcMdSpi;

// Prevent SWIG from generating constructor/destructor for abstract class
%nodefaultctor CThostFtdcMdApi;
%nodefaultdtor CThostFtdcMdApi;

%include "ThostFtdcUserApiDataType.h"
%include "ThostFtdcUserApiStruct.h"
%include "ThostFtdcMdApi.h"
