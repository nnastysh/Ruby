import React from 'react';

function CategoriesOfVisitors(props) {
    return (
        <div>
            <h1>These categories of visitors are from the API</h1>
            {props.categories && props.categories.length > 0 ? (
                props.categories.map((category) => (
                    <div key={category.id}>
                        <h2>Category: {category.categories}</h2>
                        <p>Amount Group ID: {category.amount_group_id}</p>
                        <p>Created At: {category.created_at}</p>
                        <p>Updated At: {category.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No categories available</p>
            )}
        </div>
    );
}

export default CategoriesOfVisitors;