/* Clening Data in SQL Queries */

Select* 
From Tap02.dbo.NashvilleHousing

--Standardize Date Format

Select SaleDateConverted, CONVERT(Date, SaleDate)
From Tap02.dbo.NashvilleHousing

Update NashvilleHousing 
SET SaleDate = CONVERT(Date, SaleDate)

ALTER TABLE NashvilleHousing 
Add SaledateConverted Date;

Update NashvilleHousing 
SET SaleDateConverted = CONVERT(Date, SaleDate)


-- Populate Property Address data

Select*
From Tap02.dbo.NashvilleHousing
--Where PropertyAddress is NULL
order by ParcelID


Select a.ParcelID, a.PropertyAddress, b.ParcelID, b.PropertyAddress, isnull (a.PropertyAddress, b.PropertyAddress)
From Tap02.dbo.NashvilleHousing a 
Join Tap02.dbo.NashvilleHousing b 
on a.parcelID = b.ParcelID
AND a.[UniqueID] <> b.[UniqueID]
 Where a.PropertyAddress is null

 Update a 
 Set PropertyAddress = isnull (a.PropertyAddress, b.PropertyAddress)
 From Tap02.dbo.NashvilleHousing a 
 Join Tap02.dbo.NashvilleHousing b 
   on a.parcelID = b.ParcelID
   AND a.[UniqueID] <> b.[UniqueID]
 Where a.PropertyAddress is null

 ---Breaking out address into Individuals Columns (Address, City, State)

 Select PropertyAddress
From Tap02.dbo.NashvilleHousing
--Where PropertyAddress is NULL
--order by ParcelID

SELECT
SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress)-1) as Address
,SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress)+1, LEN(PropertyAddress)) as Address
From Tap02.dbo.NashvilleHousing


ALTER TABLE NashvilleHousing 
Add PropertySpliteAddress NVARCHAR(255);

Update NashvilleHousing 
SET PropertySpliteAddress = SUBSTRING(PropertyAddress, 1, CHARINDEX(',', PropertyAddress)-1)


ALTER TABLE NashvilleHousing 
Add PropertySpliteCity NVARCHAR(255);

Update NashvilleHousing 
SET PropertySpliteCity = SUBSTRING(PropertyAddress, CHARINDEX(',', PropertyAddress)+1, LEN(PropertyAddress)) 

Select*
From Tap02.dbo.NashvilleHousing

-- Owner Breaking out address into Individuals Columns (Address, City, State)

Select 
Parsename (Replace(OwnerAddress, ',', '.'),3)
,Parsename (Replace(OwnerAddress, ',', '.'),2)
,Parsename (Replace(OwnerAddress, ',', '.'),1)
From Tap02.dbo.NashvilleHousing

ALTER TABLE NashvilleHousing 
Add OwnerSpliteAddress NVARCHAR(255);

Update NashvilleHousing 
SET OwnerSpliteAddress = Parsename (Replace(OwnerAddress, ',', '.'),3)


ALTER TABLE NashvilleHousing 
Add OwnerSpliteCity NVARCHAR(255);

Update NashvilleHousing 
SET OwnerSpliteCity = Parsename (Replace(OwnerAddress, ',', '.'),2)

ALTER TABLE NashvilleHousing 
Add OwnerSpliteState NVARCHAR(255);

Update NashvilleHousing 
SET OwnerSpliteState = Parsename (Replace(OwnerAddress, ',', '.'),1)


Select*
From Tap02.dbo.NashvilleHousing

---Change Y and N to Yes and No in "Sold as Vacant" field
Select Distinct (SoldAsVacant), Count(SoldAsVacant)
From Tap02.dbo.NashvilleHousing
Group by SoldAsVacant
order by 2



Select SoldAsVacant
,Case when SoldAsVacant = 'Y' Then 'Yes'
    when SoldAsVacant = 'N' Then 'No'
    Else soldAsVacant
    END
From Tap02.dbo.NashvilleHousing

Update NashvilleHousing 
SET SoldAsVacant = Case when SoldAsVacant = 'Y' Then 'Yes'
    when SoldAsVacant = 'N' Then 'No'
    Else soldAsVacant
    END

--Remove Duplicates----------------------
With RowNumCTE AS(
Select*,
ROW_NUMBER() OVER(
    PARTITION BY 
     ParcelID,
     PropertyAddress,
     SalePrice,
     SaleDate,
     LegalReference
     Order BY
     UniqueID 
) row_num
From Tap02.dbo.NashvilleHousing  
--order by ParcelID
)
Delete
From RowNumCTE 
Where row_num > 1
--order by PropertyAddress 



--Delete Unused Columns----------------------------------

Select *
From Tap02.dbo.NashvilleHousing 

Alter Table Tap02.dbo.NashvilleHousing 
Drop COLUMN OwnerAddress, TaxDistrict, PropertyAddress

Alter Table Tap02.dbo.NashvilleHousing 
Drop COLUMN SaleDate