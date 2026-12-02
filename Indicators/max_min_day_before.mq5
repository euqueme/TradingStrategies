#property indicator_chart_window
#property indicator_buffers 2
#property indicator_plots   2

#property indicator_label1  "Maximo Anterior"
#property indicator_type1   DRAW_LINE
#property indicator_color1  clrDodgerBlue
#property indicator_width1  2

#property indicator_label2  "Minimo Anterior"
#property indicator_type2   DRAW_LINE
#property indicator_color2  clrCrimson
#property indicator_width2  2

double MaxBuffer[];
double MinBuffer[];

int OnInit() {
   SetIndexBuffer(0, MaxBuffer, INDICATOR_DATA);
   SetIndexBuffer(1, MinBuffer, INDICATOR_DATA);
   return(INIT_SUCCEEDED);
}

int OnCalculate(const int rates_total, const int prev_calculated, const datetime &time[],
                const double &open[], const double &high[], const double &low[],
                const double &close[], const long &tick_volume[], const long &volume[], const int &spread[]) {
   for(int i = prev_calculated; i < rates_total; i++) {
      int shift = iBarShift(_Symbol, PERIOD_D1, time[i]);
      if(shift >= 0) {
         MaxBuffer[i] = iHigh(_Symbol, PERIOD_D1, shift + 1);
         MinBuffer[i] = iLow(_Symbol, PERIOD_D1, shift + 1);
      }
   }
   return(rates_total);
}
