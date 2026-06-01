%module(directors="1") thosttraderapi
%{
#include "ThostFtdcTraderApi.h"
#include <codecvt>
#include <locale>
#include <vector>
#include <string>
using namespace std;
// macOS uses UTF-8 natively, no GBK conversion needed
%}

// macOS: UTF-8 native, passthrough char arrays without GBK→UTF-8 conversion
// (Unlike Windows/Linux versions that need GBK→UTF-8 codecvt)

%feature("director") CThostFtdcTraderSpi;

// Prevent SWIG from generating constructor/destructor for abstract class
%nodefaultctor CThostFtdcTraderApi;
%nodefaultdtor CThostFtdcTraderApi;

// Ignore conflicting constant definitions
%ignore THOST_FTDC_VTC_BankBankToFuture;
%ignore THOST_FTDC_VTC_BankFutureToBank;
%ignore THOST_FTDC_VTC_FutureBankToFuture;
%ignore THOST_FTDC_VTC_FutureFutureToBank;
%ignore THOST_FTDC_FTC_BankLaunchBankToBroker;
%ignore THOST_FTDC_FTC_BrokerLaunchBankToBroker;
%ignore THOST_FTDC_FTC_BankLaunchBrokerToBank;
%ignore THOST_FTDC_FTC_BrokerLaunchBrokerToBank;

%include "ThostFtdcUserApiDataType.h"
%include "ThostFtdcUserApiStruct.h"
%include "ThostFtdcTraderApi.h"
