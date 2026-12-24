class Solution {
    public int maxProfit(int[] arr) {
        int n=arr.length;
        if(n==0)
            return 0;
            int maxp=0;
            int minele=arr[0];
        for(int i =1;i<n;i++)
        {
            if(arr[i]<minele)
                minele=arr[i];
            maxp=Math.max(maxp, arr[i]-minele);
        }
        return maxp;
    }
}