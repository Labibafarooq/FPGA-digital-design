def kmeans_assign_clusters(numbers, final_centers):
  clusters = i in range (len (final_centers))
  
  for n in number:
  closet_cluster =0;
  min_distance = float()
  
  for i, center (final_centers):
  distance= abs(n- center)
 
 if dist < min_distance:
 min_distance=distance;
 
 
 clusters[closet_cluster].append(n)
 
 return clusters
